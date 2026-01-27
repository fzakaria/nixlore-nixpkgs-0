From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-vibe: 1.3.5 -> 2.0.0
Date: Tue, 27 Jan 2026 22:26:52 +0000
Message-ID: <484472.c3807831231@nixpkgs.nixlore.dev>
In-Reply-To: <484472@nixpkgs.nixlore.dev>
References: <484472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484472#issuecomment-3807831231
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Where is debugpy?
> > 
> > 
> > I think [debugpy](https://github.com/mistralai/mistral-vibe/compare/v1.3.5...v2.0.0#diff-06572a96a58dc510037d5efa622f9bec8519bc1beab13c9f251e97e657a9d4edurl) is only for the development of the package. In the diff it is only mentioned in [.vscode/launch.json](https://github.com/mistralai/mistral-vibe/compare/v1.3.5...v2.0.0#diff-bd5430ee7c51dc892a67b3f2829d1f5b6d223f0fd48b82322cfd45baf9f5e945) and in the change logs.
> 
> It's also here: https://github.com/mistralai/mistral-vibe/blob/d33db9fff8876b2653ab160e265cbb4388964975/vibe/acp/entrypoint.py#L51

Yes, but then this confirms that it is a dev dependency, and actually not required at runtime.
