From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.tensorflow: 2.19.0 -> 2.20.0
Date: Thu, 28 Aug 2025 13:19:43 +0000
Message-ID: <436579.c3233480381@nixpkgs.nixlore.dev>
In-Reply-To: <436579@nixpkgs.nixlore.dev>
References: <436579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436579#issuecomment-3233480381
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `tf-keras` has not been updated to be compatible with `tensorflow` 2.20.0.
People have asked about it (https://github.com/keras-team/tf-keras/issues/857) but there is still no news from the devs.
Maybe we should just mark it as broken for the time being.
