From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sasl-xoauth2: init at 0.27
Date: Mon, 11 Aug 2025 15:20:25 +0000
Message-ID: <432579.c3175336824@nixpkgs.nixlore.dev>
In-Reply-To: <432579@nixpkgs.nixlore.dev>
References: <432579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432579#issuecomment-3175336824
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @yzhou216 for all the awesome catches! I have bumped the version to 0.27, added update script, and wrapped the binary to extend PATH with `pythonEnv` following the best practice.
