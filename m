From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jj-fzf: 0.33.0 -> 0.34.0
Date: Sat, 18 Oct 2025 23:32:23 +0000
Message-ID: <448133.c3419062450@nixpkgs.nixlore.dev>
In-Reply-To: <448133@nixpkgs.nixlore.dev>
References: <448133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448133#issuecomment-3419062450
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken:

```
$ ./results/jj-fzf-aarch64-darwin/bin/jj-fzf
/nix/store/5pjygd5cs0hvimv0zj5gb89h3jdgs271-jj-fzf-0.34.0/bin/.jj-fzf-wrapped: line 8: /nix/store/5pjygd5cs0hvimv0zj5gb89h3jdgs271-jj-fzf-0.34.0/bin/lib/setup.sh: No such file or directory
```

See https://github.com/tim-janik/jj-fzf/commit/09b34bc1b96c0acedfabc0a82504ef68f149b82a
