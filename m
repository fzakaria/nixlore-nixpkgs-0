From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libphonenumber: split outputs
Date: Sun, 11 Jan 2026 20:04:57 +0000
Message-ID: <479123.c3735641918@nixpkgs.nixlore.dev>
In-Reply-To: <479123@nixpkgs.nixlore.dev>
References: <479123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479123#issuecomment-3735641918
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes the dependency of `gnome-shell` on `boost^dev`. The packages marked broken are actually marked insecure due to libolm, but still build fine locally.
