From: "eskytthe" <eskytthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-state-metrics: 2.19.1 -> 2.20.0
Date: Thu, 20 Aug 2026 06:39:33 +0000
Message-ID: <553948.r4979771368@nixpkgs.nixlore.dev>
In-Reply-To: <553948@nixpkgs.nixlore.dev>
References: <553948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553948#pullrequestreview-4979771368
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

**nixpkgs-review  output and comand line test**
``` 
nixpkgs-review pr 553948

...
[nix-shell:~/.cache/nixpkgs-review/pr-553948]$ cat report.md
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 553948`
Commit: `457823c6d9b094e9a5d0e267fa9ce59b0058b8bb`

---
### `x86_64-linux`
<details>
  <summary>:white_check_mark: 1 package built:</summary>
  <ul>
    <li>kube-state-metrics</li>
  </ul>
</details>


[nix-shell:~/.cache/nixpkgs-review/pr-553948]$ results/kube-state-metrics-x86_64-linux/bin/kube-state-metrics --help
kube-state-metrics is a simple service that listens to the Kubernetes API server and generates metrics about the state of the objects.

Usage:
  kube-state-metrics [flags]
```

Reviewed-by: eskytthe <eskytthe@users.noreply.github.com>
