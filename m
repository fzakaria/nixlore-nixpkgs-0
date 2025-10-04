From: "bivsk" <bivsk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flood-for-transmission: config file doesn't exist
Date: Sat, 04 Oct 2025 21:01:33 +0000
Message-ID: <448559.c3368537866@nixpkgs.nixlore.dev>
In-Reply-To: <448559@nixpkgs.nixlore.dev>
References: <448559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448559#issuecomment-3368537866
X-GitHub-Login: bivsk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a workaround https://github.com/NixOS/nixpkgs/pull/371241 adds an input attribute to set the configuration at build-time (though it's still hardcoded to the build-time value). It would be ideal if we could persist the config somewhere outside of the derivation (maybe under `/var/lib/transmission/`)?

The location was what I was confused about as well. Can we leverage `services.transmission.home` and just place it there?
