From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation needed for migrating Grafana secret key
Date: Sat, 28 Feb 2026 21:19:48 +0000
Message-ID: <495278.c3977885828@nixpkgs.nixlore.dev>
In-Reply-To: <495278@nixpkgs.nixlore.dev>
References: <495278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495278#issuecomment-3977885828
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for the response! But I still need the original encryption key to re-encrypt, right? And what happens if I deploy with a new key? Based on the docs it's not going to automatically re-encrypt, so do I need to do that before updating or afterwards, or does it not matter? I would assume Bad Things™ happen if I simply start up the service after changing the encryption key setting, without also re-encrypting the data. And I don't know how easy it is to recover from that. Other services I've dealt with will _ignore_ old encrypted data and act as if it doesn't even exist, which can make it really difficult to merge the old data with the new.
