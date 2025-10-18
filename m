From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] performous: fix build with cmake 4
Date: Sat, 18 Oct 2025 19:46:20 +0000
Message-ID: <453189.c3418767120@nixpkgs.nixlore.dev>
In-Reply-To: <453189@nixpkgs.nixlore.dev>
References: <453189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453189#issuecomment-3418767120
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we apply this patch instead? (to `ced-src`)
```nix
(fetchpatch {
  url = "https://github.com/performous/compact_enc_det/commit/28f46c18c60b851773b0ff61f3ce416fb09adcf3.patch?full_index=1";
  hash = "sha256-7R4+hPxxJwkUQsa1W81Vx2s88U9NG6UW/ZVvYpe2zDA=";
})
```
