From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.pyml: fix hash mismatch error
Date: Tue, 23 Dec 2025 03:23:34 +0000
Message-ID: <471233.c3684937006@nixpkgs.nixlore.dev>
In-Reply-To: <471233@nixpkgs.nixlore.dev>
References: <471233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471233#issuecomment-3684937006
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm completely bamboozled. Did they change the source again?

Because it seems like @stepbrobd also got the same hash I did when they did the prefetch. But now it's different again?


```
❯ nix store prefetch-file --json --unpack $(nix eval --raw '.#ocamlPackages.pyml.src.url')
{
  "hash": "sha256-0Yy5T/S3Npwt0XJmEsdXGg5AXYi9vV9UG9nMSzz/CEc=",
  "storePath": "/nix/store/jj7xxs6jsnfdabra7j2yvf0gipcvyisl-20231101.tar.gz"
}
```

for me

I diffed the sources: https://gist.github.com/DieracDelta/cdec6808523e96f4995b653e1980e740 and it seems like the moved the tag again?
