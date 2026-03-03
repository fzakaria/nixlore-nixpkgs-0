From: "unhammer" <unhammer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udpipe1: init at version 1.4.0
Date: Tue, 03 Mar 2026 08:32:36 +0000
Message-ID: <458819.c3989492573@nixpkgs.nixlore.dev>
In-Reply-To: <458819@nixpkgs.nixlore.dev>
References: <458819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458819#issuecomment-3989492573
X-GitHub-Login: unhammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems udpipe's build system doesn't support aarch64, there's a PR at https://github.com/ufal/cpp_builtem/pull/2 (seems like maintainer simply hasn't had time to review).

Should I just 

```diff
     mainProgram = "udpipe";
     platforms = lib.platforms.all;
+    badPlatforms = [ "aarch64-linux" ];
   };
 })
```

@iamanaws  ?
