From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] mesa.llvmpipeHook: fix GLX, add GBM, add comments
Date: Sat, 26 Jul 2025 11:44:48 +0000
Message-ID: <428569.c3121676887@nixpkgs.nixlore.dev>
In-Reply-To: <428569@nixpkgs.nixlore.dev>
References: <428569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428569#issuecomment-3121676887
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

may be out of topic, if we want to do some opencl related check. we may need to set 
```
export OCL_ICD_VENDORS="@mesa_opencl@/etc/OpenCL/vendors"
``` 
since mesa^opencl is heavy, should we separate this to another hook?
