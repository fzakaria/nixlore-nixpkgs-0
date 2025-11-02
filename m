From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wheelwizard: init at 2.3.3
Date: Sun, 02 Nov 2025 18:03:18 +0000
Message-ID: <451649.r3408896617@nixpkgs.nixlore.dev>
In-Reply-To: <451649@nixpkgs.nixlore.dev>
References: <451649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451649#pullrequestreview-3408896617
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting this log at runtime, even though the application seems to render fine:

```
[19:01:12 ERR] Unable to initialize GLX-based rendering: System.DllNotFoundException: Unable to load shared library 'libGL.so.1' or one of its dependencies. In order to help diagnose loading problems, consider using a tool like strace. If you're using glibc, consider setting the LD_DEBUG environment variable: 
```

Other Avalonia-based dotnet apps seem to add a few extra runtime dependencies:

https://github.com/NixOS/nixpkgs/blob/b9c04f1e1ec3d2143d3c488025065eff61944886/pkgs/by-name/ry/ryubing/package.nix#L71-L79
