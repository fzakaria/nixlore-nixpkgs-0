From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.kicost: init at 1.1.20
Date: Tue, 30 Sep 2025 19:42:09 +0000
Message-ID: <447551.r3286430472@nixpkgs.nixlore.dev>
In-Reply-To: <447551@nixpkgs.nixlore.dev>
References: <447551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447551#pullrequestreview-3286430472
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you run the on tests each packages using `nativeCheckInputs = [ pytestCheckHook ];` and also try to import them via `pythonImportsCheck = [ "[package_name]" ];` ?
