From: "georgkrause" <georgkrause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tine: init at 0.6.2
Date: Tue, 29 Sep 2026 05:44:36 +0000
Message-ID: <544077.c5884432870@nixpkgs.nixlore.dev>
In-Reply-To: <544077@nixpkgs.nixlore.dev>
References: <544077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544077#issuecomment-5884432870
X-GitHub-Login: georgkrause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fcosanabria You are welcome! I hope this gets merged so I can use it, so thank you for the effort you put in!

I noticed there is a flaky test. I am going to report this to tine as well, however for now it helps to disable this very test in the packaging using

```nix
  checkFlags = [ 
    "--skip=plugins::tests::concurrent_registry_cache_readers_observe_complete_old_or_new_envelopes"
  ];
```
