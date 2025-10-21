From: "Kruziikrel13" <Kruziikrel13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: What is the correct thing to do when multiple executables for `cli` and `gui` versions of an app?
Date: Tue, 21 Oct 2025 05:43:49 +0000
Message-ID: <452831.c3424778972@nixpkgs.nixlore.dev>
In-Reply-To: <452831@nixpkgs.nixlore.dev>
References: <452831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452831#issuecomment-3424778972
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two outputs?

```nix
outputs = [ "gui" "cli" ];
```
