From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.*-oss: 2025.3.* -> 2026.1.*; migrate build process to bazel_8
Date: Mon, 15 Jun 2026 09:09:42 +0000
Message-ID: <531637.c4706308900@nixpkgs.nixlore.dev>
In-Reply-To: <531637@nixpkgs.nixlore.dev>
References: <531637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531637#issuecomment-4706308900
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
2026-06-14T21:17:00.0346050Z        > ERROR: /var/empty/.cache/JetBrains/monorepo-bazel-cache (Permission denied)
2026-06-14T21:17:00.0346563Z        > ERROR: Error initializing RemoteModule
```

Pretty sure this is just an [Ubuntu-specific issue](https://ubuntu.com/blog/ubuntu-23-10-restricted-unprivileged-user-namespaces), there aren't many details logged, but I've seen similiar issues before when using GHA, which use Ubuntu Runners.

Can somebody run nixpkgs-review locally to check?
