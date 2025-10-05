From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic-greeter: Flashing underscore, fails to load login screen after recent update
Date: Sun, 05 Oct 2025 02:40:13 +0000
Message-ID: <448617.c3368695589@nixpkgs.nixlore.dev>
In-Reply-To: <448617@nixpkgs.nixlore.dev>
References: <448617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448617#issuecomment-3368695589
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor had a similar problem and we narrowed it down to `5dca5c28b4cd6ad678b4ed7f81a69d9011393e1a`. Could you verify if reverting that commit resolves your issue?
