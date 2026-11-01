From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm_1_12: init at 1.12.0
Date: Sun, 01 Nov 2026 10:51:28 +0000
Message-ID: <581676.c6556951911@nixpkgs.nixlore.dev>
In-Reply-To: <581676@nixpkgs.nixlore.dev>
References: <581676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581676#issuecomment-6556951911
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the provision patches need a deeper look.

I don't think i'm able to help here much.

@oddlama Can you help?

---

But i must say i'm also quite tempted for us to be setting a deadline, for example until 27.05, until which kanidmWithSecretProvisioning has to be gone. I haven't really loocked into either `services.kanidm.provision` vs the new native `services.kanidm.server.entryManagement.migrations` but patching around in kanidm seems quite irresponsible. If there is functionality missing that should be resolved upstream. :see_no_evil:
