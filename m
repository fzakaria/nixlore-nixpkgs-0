From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pedantix: 1.1.0 -> 1.2.1
Date: Wed, 02 Sep 2026 16:32:11 +0000
Message-ID: <559199.c5512901857@nixpkgs.nixlore.dev>
In-Reply-To: <559199@nixpkgs.nixlore.dev>
References: <559199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559199#issuecomment-5512901857
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping @Swarsel !

Hello there, should I disable the broken test here ?

```
pedantix> failures:
pedantix> 
pedantix> ---- config::tests::files_presets_override_root_config stdout ----
pedantix> 
pedantix> thread 'config::tests::files_presets_override_root_config' (1446) panicked at src/config.rs:865:9:
pedantix> assertion `left == right` failed
pedantix>   left: ["name", "pname"]
pedantix>  right: ["pname", "version"]
pedantix> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
pedantix> 
pedantix> 
pedantix> failures:
pedantix>     config::tests::files_presets_override_root_config
pedantix> 
pedantix> test result: FAILED. 117 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s
```
