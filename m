From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tree-sitter-grammars: Start specifying maintainers?
Date: Wed, 17 Dec 2025 20:24:07 +0000
Message-ID: <471795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471795
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense to, and would it be possible to, specify maintainers for individual grammars? I think historically the method has been batch updating all grammars at once with relatively minimal actual testing, which does mean having broken grammars and reverts. If grammars, like VS Code extensions in this repository if I recall correctly, had individual maintainers, they could be pinged on each update to verify things are working. To implement this would require twofold; one, document that adding a new grammar should also mean making yourself a maintainer for that grammar's package, and then two, encourage/sign yourself up to maintain relevant grammars. For example, I maintain the `tree-sitter-tera` grammar, so I would add myself to maintain the version of it here as well.

Edit: not sure who is relevant, apologies if I ping incorrectly... @teto @khaneliman @kimburgess

---
GitHub: https://github.com/NixOS/nixpkgs/issues/471795
