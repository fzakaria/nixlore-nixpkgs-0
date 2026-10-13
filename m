From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivan: 059-unstable-2025-02-20 -> 059-unstable-2026-10-15
Date: Tue, 13 Oct 2026 12:54:33 +0000
Message-ID: <573510.r5503814518@nixpkgs.nixlore.dev>
In-Reply-To: <573510@nixpkgs.nixlore.dev>
References: <573510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573510#pullrequestreview-5503814518
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looking at this right now. The desktop icon is complaining:
```
/nix/store/a8hrbc23j34hp0a398yfw37g3mffv67q-ivan.desktop/share/applications/ivan.desktop: error: (will be fatal in the future): value "ivan.png" for key "Icon" in group "Desktop Entry" is an icon name with an extension, but there should be no extension as described in the Icon Theme Specification if the value is not an absolute path
```

Not your fault ofc, but you can probably just delete the `.png` suffix,
Other than that, LGTM

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
