From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darktable: depends on insecure libsoup_2_4
Date: Tue, 29 Jul 2025 15:04:49 +0000
Message-ID: <429268.c3132958299@nixpkgs.nixlore.dev>
In-Reply-To: <429268@nixpkgs.nixlore.dev>
References: <429268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429268#issuecomment-3132958299
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use maps heavily, so I'd rather not patch it out.

Is the current released version vulnerable to some CVE? Why push onto the Dev release?

On July 29, 2025 7:53:00 AM PDT, Paul J ***@***.***> wrote:
>trespaul left a comment (NixOS/nixpkgs#429268)
>
>`osm-gps-map` hasn't had a release since 2021, although they've moved to `libsoup` 3 in the development branch. Since it's unclear when they'll have a new release, and since darktable (apparently?) depends not on a specific version but on whatever is in the package repos where it's being built, is it possible to update the nixpkgs `osm-gps-map` to a use newer (non-release) commit instead of using the 2021 release?
>
>Or would it be better to patch darktable to remove the dependency? Or leave it insecure? And/or encourage darktable to remove or replace the dependency? I don't know if it's viable or reasonable to ask `osm-gps-map` to speed up development:
>
>https://github.com/user-attachments/assets/9dba483b-87bd-4887-a1a9-2cf393464919
>
>--
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/issues/429268#issuecomment-3132913126
>You are receiving this because you were mentioned.
>
>Message ID: ***@***.***>
