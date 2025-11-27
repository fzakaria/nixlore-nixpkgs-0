From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glide-browser: init
Date: Thu, 27 Nov 2025 16:07:31 +0000
Message-ID: <447604.c3586608983@nixpkgs.nixlore.dev>
In-Reply-To: <447604@nixpkgs.nixlore.dev>
References: <447604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447604#issuecomment-3586608983
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to build:

full log: https://gist.github.com/magnetophon/99162509eb5f3312652961949f57ba91

--------- Report for 'x86_64-linux' ---------
2 packages failed to build:
glide-browser glide-browser.debug

Logs can be found under:
/home/bart/.cache/nixpkgs-review/pr-447604-1/logs

error: build log of '/nix/store/ndjw66wmzpwrp7nwdmnwrax60laiypcx-glide-browser-unwrapped-0.1.54a.drv^*' is not available
error: build log of '/nix/store/ndjw66wmzpwrp7nwdmnwrax60laiypcx-glide-browser-unwrapped-0.1.54a.drv^*' is not available
error: build log of '/nix/store/y38b6a2srvmhr9if45qpiba94x69s401-glide-browser-unwrapped-0.1.54a-debug' is not available
error: build log of '/nix/store/rs4ncy0clcgc5rvasx7zd7k6gq9psfkk-glide-browser-unwrapped-0.1.54a' is not available
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 447604`
Commit: `ff3b85a90784568165640f42ded16b2a1ea5570a`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- glide-browser
- glide-browser.debug
