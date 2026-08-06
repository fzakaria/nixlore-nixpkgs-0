From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vacask: init at 0.3.3
Date: Thu, 06 Aug 2026 13:01:18 +0000
Message-ID: <549836.c5204958942@nixpkgs.nixlore.dev>
In-Reply-To: <549836@nixpkgs.nixlore.dev>
References: <549836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549836#issuecomment-5204958942
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `aarch64-linux`
> ❌ 1 package failed to build:
> 
>     * vacask

Don't know why, but [fetching the vacask source is timing out](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/31095662671/job/92596981950#step:6:2467):

```shellSession
source> error: cannot download source from any mirror
error: Cannot build '/nix/store/s92zmw5c3llnczlw1wmzf3vw7k8xc08n-source.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/h6siqf9q50vpjbfl1a6x105kwq8pdbs8-source
       Last 17 log lines:
       > structuredAttrs is enabled
       >
       > trying https://codeberg.org/arpadbuermen/VACASK/archive/refs/tags/_0.3.3.tar.gz
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0           10:00              0
       > curl: (22) The requested URL returned error: 504
       > Warning: Problem : HTTP error. Retrying in 1 second. 3 retries left.
       >   0      0   0      0   0      0      0      0           09:59              0
       > curl: (22) The requested URL returned error: 504
       > Warning: Problem : HTTP error. Retrying in 2 seconds. 2 retries left.
       >   0      0   0      0   0      0      0      0           09:59              0
       > curl: (22) The requested URL returned error: 504
       > Warning: Problem : HTTP error. Retrying in 4 seconds. 1 retry left.
       >   0      0   0      0   0      0      0      0           09:59              0
       > curl: (22) The requested URL returned error: 504
       > error: cannot download source from any mirror
       For full logs, run:
         nix log /nix/store/s92zmw5c3llnczlw1wmzf3vw7k8xc08n-source.drv
```
