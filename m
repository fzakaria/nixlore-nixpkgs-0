From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: make withPlugins support replacements
Date: Thu, 07 Aug 2025 12:17:05 +0000
Message-ID: <430941.c3163946279@nixpkgs.nixlore.dev>
In-Reply-To: <430941@nixpkgs.nixlore.dev>
References: <430941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430941#issuecomment-3163946279
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, bad wording...

Lifting `doInstallCheck` into `withPlugins` args allows users to disable the install check phase more easily (rn you'll have to override the derivation to disable it).

The comment on error msg is a reminder to add [informative console outputs](https://github.com/NixOS/nixpkgs/pull/417247/files#diff-475c7813feba104cf90455baba7b8350bad6edd2bc5a629f3fd6747d929afa02R97) in case of failures ;)
