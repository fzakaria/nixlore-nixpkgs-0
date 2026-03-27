From: "XDuskAshes" <XDuskAshes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Feature Request/Suggestion - Limine] Customizable boot menu
Date: Fri, 27 Mar 2026 21:42:59 +0000
Message-ID: <504233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504233
X-GitHub-Login: XDuskAshes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since there is no Feature Request/Suggestion template, here I am. I also have not found such a feature in the Limine module, if there is one please correct me.

# Description of feature
The ability to customize the boot menu instead of having every generation stuffed into one collapsible. For example, something like `latestGenerationSeparate` that would separate it while retaining the collapsible. Or perhaps something like `latestGeneration.separate` and `latestGeneration.displayName` so that it's separate and has a custom display name.

I am aware this may be practically impossible, but I thought I'd suggest either way.

# Rationale
While it is "technically" possible if you like fussing with your boot config every single time you rebuild, nobody realistically has time for that. This would really be mostly aesthetic to line up with how GRUB works on NixOS (last I checked anyway) with the latest generation on top and all the others behind a separate menu.

# Ping maintainers
@JohnRTitor 
@lzcunt 
@Prince213 
@programmerlexi 
@ryand56

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504233
