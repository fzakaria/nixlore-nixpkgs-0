From: "KenMacD" <KenMacD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwen-code: 0.0.11 -> 0.0.12
Date: Mon, 22 Sep 2025 19:55:07 +0000
Message-ID: <444618.c3321222630@nixpkgs.nixlore.dev>
In-Reply-To: <444618@nixpkgs.nixlore.dev>
References: <444618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444618#issuecomment-3321222630
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure exactly what's wrong yet, but just tried https://github.com/NixOS/nixpkgs/commit/d6eb38a3ea9e17a98607cffa60129508ec8f631a and I get the error message:

```
Failed to login. Message: Missing tiktoken_bg.wasm
```

Then if I attempt to log in again I get:

```
Failed to login. Message: Failed to initialize Qwen: QwenContentGenerator2 is not a constructor
```

Even though it looks like the authentication succeeded:

```
Waiting for authorization...

polling for token...
Flushing log events to RUM.
polling for token...
polling for token...
polling for token...
Authentication successful! Access token obtained.
```

Not yet sure if it's something local that's causing it, just posting in case others see similar.
