From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tts-mod-vault: init at 1.3.0
Date: Fri, 03 Oct 2025 01:43:04 +0000
Message-ID: <447885.r3297040992@nixpkgs.nixlore.dev>
In-Reply-To: <447885@nixpkgs.nixlore.dev>
References: <447885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447885#pullrequestreview-3297040992
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Seems like the Darwin (MacOS) builds are broken. By the looks of it, things are just actually missing. 

Unless you have a system to test it on, i recommend just setting the platform to be only linux in the "meta" section. Its better to not say you support something than to say you do but have it broken.
