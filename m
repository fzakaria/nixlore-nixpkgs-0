From: "Tarinaky" <Tarinaky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lychee has Broken Access Control in SharingController::listAll() leaks private album sharing metadata to unauthorized users
Date: Sat, 11 Apr 2026 10:14:20 +0000
Message-ID: <508873.c4229251541@nixpkgs.nixlore.dev>
In-Reply-To: <508873@nixpkgs.nixlore.dev>
References: <508873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508873#issuecomment-4229251541
X-GitHub-Login: Tarinaky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue appears to be for a different software that shares the same
name.

On Sat, 11 Apr 2026, 09:51 nixpkgs-security-tracker[bot], <
***@***.***> wrote:

> *nixpkgs-security-tracker[bot]* created an issue (NixOS/nixpkgs#508873)
> <https://github.com/NixOS/nixpkgs/issues/508873>
>
>    - CVE-2026-39957 <https://nvd.nist.gov/vuln/detail/CVE-2026-39957>
>    - Nixpkgs security tracker issue
>    <http://tracker.security.nixos.org/issues/NIXPKGS-2026-1043>
>    - affected package maintainers: cc @Tarinaky
>    <https://github.com/Tarinaky>, @ZachDavies
>    <https://github.com/ZachDavies>
>
> Description
>
> Lychee is a free, open-source photo-management tool. Prior to 7.5.4, a SQL
> operator-precedence bug in SharingController::listAll() causes the
> orWhereNotNull('user_group_id') clause to escape the ownership filter
> applied by the when() block. Any authenticated non-admin user with upload
> permission who owns at least one album can retrieve all user-group-based
> sharing permissions across the entire instance, including private albums
> owned by other users. This vulnerability is fixed in 7.5.4.
> References
>
>    - GHSA-4v4c-g2jv-4g25
>    <https://github.com/LycheeOrg/Lychee/security/advisories/GHSA-4v4c-g2jv-4g25>
>    (x_refsource_CONFIRM)
>    - LycheeOrg/Lychee#4264 <https://github.com/LycheeOrg/Lychee/pull/4264>
>    (x_refsource_MISC)
>    - ***@***.***
>    <https://github.com/LycheeOrg/Lychee/commit/76a3f0513eca6458bf7f8c337c1ad65e59b22bcb>
>    (x_refsource_MISC)
>
> Affected packages
>
>    - LycheeSlicer ***@***.***, ***@***.***)
>    - lycheeslicer ***@***.***)
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/508873>, or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AABNNK7D22Y2LIFZ6TMSPAD4VIBPLAVCNFSM6AAAAACXUZZLTSVHI2DSMVQWIX3LMV43ASLTON2WKOZUGI2DGOBUGM2DKNA>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
