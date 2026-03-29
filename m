From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.skanlite: crash with "Could not register app ID"
Date: Sun, 29 Mar 2026 09:33:27 +0000
Message-ID: <504647.c4149788513@nixpkgs.nixlore.dev>
In-Reply-To: <504647@nixpkgs.nixlore.dev>
References: <504647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504647#issuecomment-4149788513
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That warning is a red herring, what's crashing is likely one of your SANE plugins. Please run `coredumpctl info` and post the output.
