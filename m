From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request to remove: Highscore
Date: Sat, 09 May 2026 15:42:34 +0000
Message-ID: <518423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518423
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa @chuangzhu 

Alice, the maintainer of Highscore, has requested it not be packaged until there's an initial release. Alice has also reported that some cores are not packaged correctly and will not work, including highscore-mupen64plus not having some required plugins:
> parallel-rdp/rsp, -rdp patched because upstream is not a m64p plugin
> and gliden64 and rsp-hle

Desmume in highscore is no longer being maintained and should be replaced with melonds. blastem and gearsystem are also no longer maintained in highscore, and are replaced by `genesis-plus-gx`.

Perhaps the package can be delisted or disabled until theres an initial release?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/518423
