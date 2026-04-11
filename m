From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seaweedfs: 4.18 -> 4.19
Date: Sat, 11 Apr 2026 09:35:47 +0000
Message-ID: <508217.c4229199201@nixpkgs.nixlore.dev>
In-Reply-To: <508217@nixpkgs.nixlore.dev>
References: <508217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508217#issuecomment-4229199201
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I cant seems to reproduce the test failure locally on my machine:
> 
> ```
> seaweedfs> ok   github.com/seaweedfs/seaweedfs/weed/pb/schema_pb        0.001s
> seaweedfs> ok   github.com/seaweedfs/seaweedfs/weed/plugin/worker       0.116s
> seaweedfs> ok   github.com/seaweedfs/seaweedfs/weed/plugin/worker/iceberg       0.183s
> seaweedfs> ok   github.com/seaweedfs/seaweedfs/weed/query/engine        0.033s
> ```

That's true, indeed, I run it myself and the package is building correctly.

@azahi - are you sure you are running it in a clean environment?
