From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ois: fix cmake 4 compatibility
Date: Thu, 09 Oct 2025 21:46:45 +0000
Message-ID: <449741.c3387585903@nixpkgs.nixlore.dev>
In-Reply-To: <449741@nixpkgs.nixlore.dev>
References: <449741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449741#issuecomment-3387585903
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sirius902 thank you for your message!

I'm kinda confused, *why* this works. OIS didn't get any updates since years. Why do we need to patch this line out now?
I understand that this line creates the problem, but why would it be there in the first place?

But if it works, I'm okay with it.

I'll wait for the upstream pr to get updated, so I can fetch the patch from there or even better: update the package, when the pr gets pulled.
Otherwise I can create a new pr upstream or add this patch here in nixpkgs only.

The package builds on darwin, so this shouldn't have any side effects, I think.

Please ping me, when there are any updates upsteam.
