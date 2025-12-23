From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Tue, 23 Dec 2025 11:54:26 +0000
Message-ID: <463029.c3686379058@nixpkgs.nixlore.dev>
In-Reply-To: <463029@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#issuecomment-3686379058
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you try to clean-up the tests and also add in this PR? Maybe we don't want to always run it (e.g., add to the `nixos-rebuild-ng.tests.passthru`), but having those tests would be useful for making sure that we are not breaking this funcionality in the future.

Cleaned up and added - still not super thrilled by some parts, but might be sufficient for now.
