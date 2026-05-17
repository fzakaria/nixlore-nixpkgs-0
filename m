From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Sun, 17 May 2026 05:01:09 +0000
Message-ID: <506700.c4469398439@nixpkgs.nixlore.dev>
In-Reply-To: <506700@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#issuecomment-4469398439
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xworld21 Could you help run the following command?

```nix
nixpkgs-review pr 506700 -p tests --package-regex="texlive.*"
```

You could add the `--post-result` flag to the above command or type `nixpkgs-review --post-result` inside the review shell. You could also run without posting the result repeatedly to rule out transient build failures before posting the result.
