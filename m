From: "KellanStevens" <KellanStevens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unifi-endpoint: init at 1.0.4-20; nixos/unifi-endpoint: init
Date: Thu, 24 Sep 2026 11:28:30 +0000
Message-ID: <566483.c5813169918@nixpkgs.nixlore.dev>
In-Reply-To: <566483@nixpkgs.nixlore.dev>
References: <566483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566483#issuecomment-5813169918
X-GitHub-Login: KellanStevens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin @patryk27 would either of you be up for reviewing this? It's Ubiquiti's UniFi Endpoint (Identity VPN) client, packaged from the official .deb, plus a small NixOS module. cc @corngood for the single-file .NET patching (autoPatchelfHook + dontStrip).
