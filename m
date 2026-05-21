From: "ItsAzM8" <ItsAzM8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_26.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Thu, 21 May 2026 10:10:39 +0000
Message-ID: <504935.c4507074839@nixpkgs.nixlore.dev>
In-Reply-To: <504935@nixpkgs.nixlore.dev>
References: <504935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504935#issuecomment-4507074839
X-GitHub-Login: ItsAzM8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just pushed a fix for the nvidia fabricmanager that ships with the default nvidia datacentre drivers. Causes NVIDIA drivers to not build when `hardware.nvidia.datacenter.enable=true`.

PR: https://github.com/NixOS/nixpkgs/pull/521898
First reported in this issue: https://github.com/NixOS/nixpkgs/issues/519867
