From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: add frontend build support to fix missing app/dist (fixes darwin)
Date: Thu, 20 Nov 2025 14:21:16 +0000
Message-ID: <463322.rc2546253206@nixpkgs.nixlore.dev>
In-Reply-To: <463322.patch.1ea9b6337cfc@nixpkgs.nixlore.dev>
References: <463322@nixpkgs.nixlore.dev> <463322.patch.1ea9b6337cfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463322#discussion_r2546253206
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix

```suggestion
++ lib.optionals enableVulkan [
  ccache
]
++ lib.optionals withUi [
  nodejs
  npmHooks.npmConfigHook
];
```
