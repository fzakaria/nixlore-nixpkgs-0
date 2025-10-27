From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.elegoo_printer: init at 2.3.5
Date: Mon, 27 Oct 2025 13:44:16 +0000
Message-ID: <456064.c3451365796@nixpkgs.nixlore.dev>
In-Reply-To: <456064@nixpkgs.nixlore.dev>
References: <456064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456064#issuecomment-3451365796
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also run the tests.

```nix
  nativeCheckInputs = [ pytestCheckHook ];
```
