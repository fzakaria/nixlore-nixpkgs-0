From: "cmdorexe" <cmdorexe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 1c enterprise client: init at (8.3.27.1606)
Date: Mon, 06 Oct 2025 15:53:32 +0000
Message-ID: <447739.c3372440238@nixpkgs.nixlore.dev>
In-Reply-To: <447739@nixpkgs.nixlore.dev>
References: <447739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447739#issuecomment-3372440238
X-GitHub-Login: cmdorexe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acid-bong, thank you very much for your time and effort in reviewing our changes.

Initially, this PR was about only one package, but during the work it was splited now for includes 3(4) packages(Client depends  Server and Common; Server depends common).  So I tried to format all changes according to the community practices.

Could you please check if correct formatted?
1c-enterprise-client working well, package is stable now. The 1c-enterprise-server needs additional configuration (systemd, usr1cv8, grp1c8, etc.).

This PR primarily focuses on the 1c-enterprise-client.

My best regards.
