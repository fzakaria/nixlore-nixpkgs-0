From: "hey2022" <hey2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankiAddons.ajt-card-management: init at 25.10.14.0
Date: Sat, 03 Jan 2026 09:14:10 +0000
Message-ID: <459939.c3706916002@nixpkgs.nixlore.dev>
In-Reply-To: <459939@nixpkgs.nixlore.dev>
References: <459939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459939#issuecomment-3706916002
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello! Consider installing the add-on from here: [Ajatt-Tools/learn-now-button/releases/latest/download/card_management.ankiaddon](https://github.com/Ajatt-Tools/learn-now-button/releases/latest/download/card_management.ankiaddon)
> 
> Using `git clone` might work but it means getting the latest commit which may contain unfinished code and may not work correctly at all.

Hi, this package packages the addon from the latest pinned release (25.10.14.0), so the code contained will be the same as the release download.

The pull request https://github.com/Ajatt-Tools/learn-now-button/pull/9 is for upstreaming a fix needed to clone your addon submodule on systems without ssh authentication like CI. It would be helpful if you could merge the pr, as I and others won't need to override the submodule download url to clone your project on restrictive environments. Thank you!
