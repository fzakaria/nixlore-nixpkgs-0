From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: avoid using singleton lists for licenses
Date: Fri, 26 Jun 2026 20:00:17 +0000
Message-ID: <535754.c4813018083@nixpkgs.nixlore.dev>
In-Reply-To: <535754@nixpkgs.nixlore.dev>
References: <535754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535754#issuecomment-4813018083
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@llakala Some like a nice pr :D 

I did ran a small test script of my own, and found over 1893 affected packages (13188 non-unique attrpaths) that have singleton list for license tho :o

- [my collect script :D](https://gist.github.com/Sigmanificient/8a1616115b68df26c44e4b4938f19ab5#file-coollect-nix)
- [raw json output](https://gist.githubusercontent.com/Sigmanificient/8a1616115b68df26c44e4b4938f19ab5/raw/d2b2a49ab03d7d45f224cb59887270c43fec6f7b/raw.json)
- [grouped by license, sub-grouped by position](https://gist.githubusercontent.com/Sigmanificient/8a1616115b68df26c44e4b4938f19ab5/raw/d2b2a49ab03d7d45f224cb59887270c43fec6f7b/refined.json)


Some of them may be generated, but we sadly dont have a way to filter them out (yet? https://github.com/NixOS/nixpkgs/issues/513818 :D)
