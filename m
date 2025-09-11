From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kernel updates for 2025-09-09
Date: Thu, 11 Sep 2025 11:47:22 +0000
Message-ID: <441608.c3280170889@nixpkgs.nixlore.dev>
In-Reply-To: <441608@nixpkgs.nixlore.dev>
References: <441608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441608#issuecomment-3280170889
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried an independent build of `linux_5_10` on 25.05 (x86_64), and it really does fail with
```
FAILED unresolved symbol filp_close
```

EDIT: I tested on 25.05, because on nixpkgs master this issue appeared closely to merging a staging-next iteration...
