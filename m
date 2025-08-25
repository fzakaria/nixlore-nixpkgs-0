From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbom-tool: init at 4.1.0
Date: Mon, 25 Aug 2025 01:15:40 +0000
Message-ID: <434631.c3218544896@nixpkgs.nixlore.dev>
In-Reply-To: <434631@nixpkgs.nixlore.dev>
References: <434631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434631#issuecomment-3218544896
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made the suggested changes regarding the CLI name, though I'm not sure about the pname.

The project is called "SBOM Tool", and it's already packaged under `sbom-tool` in other distros[^1]. If there were other conflicting packages with the same name, or nixpkgs regularly used the `microsoft-` prefix for other packages, I would agree with you. But I don't think that's the case

[^1]: https://repology.org/project/sbom-tool/versions
