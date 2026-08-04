From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: support multiple instances
Date: Tue, 04 Aug 2026 05:58:52 +0000
Message-ID: <548831.c5175193985@nixpkgs.nixlore.dev>
In-Reply-To: <548831@nixpkgs.nixlore.dev>
References: <548831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548831#issuecomment-5175193985
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't want to be repetitive but besides agreeing with the previous comments I would even advice @uwu-420 no now go forward with developing it in Nextcloud module to avoid frustration and effort that would mostly over-complicate the code and increase maintainance for a use-case that is basically unheard of in NC servers, mostly due to the existing possibilities to isolate users internally and separation via containers and reverse proxy. It you want even more isolation, you should go for multiple NixOS VM with one NC and reverse-proxy on each
