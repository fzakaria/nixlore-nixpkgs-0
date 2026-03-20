From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/profiles: remove hardened
Date: Fri, 20 Mar 2026 17:36:21 +0000
Message-ID: <501199.rc2967088228@nixpkgs.nixlore.dev>
In-Reply-To: <501199.rc2957799612@nixpkgs.nixlore.dev>
References: <501199@nixpkgs.nixlore.dev> <501199.rc2957799612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501199#discussion_r2967088228
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
> @@ -1680,9 +1680,6 @@
>    "sec-profile-graphical": [
>      "index.html#sec-profile-graphical"
>    ],
> -  "sec-profile-hardened": [
> -    "index.html#sec-profile-hardened"
> -  ],

Following in the release notes entry:
```md
- []{#sec-release-26.05-incompatibilities-profiles-hardened-removed} `profiles/hardened` has been removed, because:
```

And following in the `redirects.json`:
```json
  "sec-release-26.05-incompatibilities-profiles-hardened-removed": [
    "release-notes.html#sec-release-26.05-incompatibilities-profiles-hardened-removed",
    "index.html#sec-profile-hardened"
  ],
```

It's the same as I linked in the previous comment.
