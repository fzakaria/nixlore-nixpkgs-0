From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-26.05] Firefox: 161.0.1 -> 162.0; nss_latest: 3.133 -> 3.134
Date: Wed, 09 Dec 2026 12:22:23 +0000
Message-ID: <599772.c7550840007@nixpkgs.nixlore.dev>
In-Reply-To: <599772@nixpkgs.nixlore.dev>
References: <599772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599772#issuecomment-7550840007
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209122223.DuGZQzek_HYZDJn_MwEl0Mr4WyxMcPrAjlse1cSaXWk@z>

```
firefox-unwrapped-aarch64-darwin> In file included from /nix/var/nix/builds/nix-22166-3904364930/firefox-162.0/objdir/widget/cocoa/Unified_mm_widget_cocoa2.mm:11:
firefox-unwrapped-aarch64-darwin> /nix/var/nix/builds/nix-22166-3904364930/firefox-162.0/widget/cocoa/nsMenuItemX.mm:104:23: error: property 'preferredImageVisibility' not found on object of type 'NSMenuItem *'
firefox-unwrapped-aarch64-darwin>   104 |       mNativeMenuItem.preferredImageVisibility =
firefox-unwrapped-aarch64-darwin>       |                       ^
firefox-unwrapped-aarch64-darwin> /nix/var/nix/builds/nix-22166-3904364930/firefox-162.0/widget/cocoa/nsMenuItemX.mm:105:11: error: use of undeclared identifier 'NSMenuItemImageVisibilityVisible'
firefox-unwrapped-aarch64-darwin>   105 |           NSMenuItemImageVisibilityVisible;
firefox-unwrapped-aarch64-darwin>       |           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
firefox-unwrapped-aarch64-darwin> In file included from /nix/var/nix/builds/nix-22166-3904364930/firefox-162.0/objdir/widget/cocoa/Unified_mm_widget_cocoa2.mm:29:
firefox-unwrapped-aarch64-darwin> /nix/var/nix/builds/nix-22166-3904364930/firefox-162.0/widget/cocoa/nsMenuX.mm:151:21: error: property 'preferredImageVisibility' not found on object of type 'NSMenuItem *'
firefox-unwrapped-aarch64-darwin>   151 |     mNativeMenuItem.preferredImageVisibility = NSMenuItemImageVisibilityVisible;
firefox-unwrapped-aarch64-darwin>       |                     ^
firefox-unwrapped-aarch64-darwin> /nix/var/nix/builds/nix-22166-3904364930/firefox-162.0/widget/cocoa/nsMenuX.mm:151:48: error: use of undeclared identifier 'NSMenuItemImageVisibilityVisible'
firefox-unwrapped-aarch64-darwin>   151 |     mNativeMenuItem.preferredImageVisibility = NSMenuItemImageVisibilityVisible;
firefox-unwrapped-aarch64-darwin>       |                                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
