From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aic8800: init at 4.0+git20250410.b99ca8b6-2
Date: Fri, 09 Jan 2026 11:23:32 +0000
Message-ID: <443520.c3728508618@nixpkgs.nixlore.dev>
In-Reply-To: <443520@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520#issuecomment-3728508618
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

trying to `modprobe aic8800_fdrv` on my rock 5c lite, i get an `Exec format error`:
```
aic_load_fw: exports duplicate symbol aicwf_prealloc_txq_alloc (owned by aic8800_bsp)
modprobe: ERROR: could not insert `aic8800_fdrv`: Exec format error
```

This can't be good, i am not sure where i am holding it wrong though. This *may* be an issue with the driver.
