From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.opencv: Fails to evaluate in nixpkgs-review with local evaluation
Date: Tue, 02 Sep 2025 10:28:06 +0000
Message-ID: <439496.c3244734251@nixpkgs.nixlore.dev>
In-Reply-To: <439496@nixpkgs.nixlore.dev>
References: <439496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439496#issuecomment-3244734251
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even with aliases enabled, I still can't get `nixpkgs-review` to not get stuck on this… And evaluating the `buildInputs` still fails, because now `opencv3` is a `throw`:
```
       error: opencv3 has been removed as it is obsolete and was not used by any other package; please migrate to OpenCV 4
```

Guess I'll just not `nixpkgs-review` that PR then…
