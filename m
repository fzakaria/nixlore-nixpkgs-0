From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-tuwunel: update config names to align with tuwunel 2.* config
Date: Fri, 11 Dec 2026 09:32:17 +0000
Message-ID: <600487.c7616138906@nixpkgs.nixlore.dev>
In-Reply-To: <600487@nixpkgs.nixlore.dev>
References: <600487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600487#issuecomment-7616138906
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211093217.2A-ipJjBiDe9hCGnsTEJTFJ38YKO50ldi85mpTg9zJc@z>

Excellent PR.  Thank you!

@Kruemmelspalter Could we also add a note in `doc/release-notes/rs-2705.section.md`, in Other Notable Changes, that mentions that the config file format has changed, links to the [example](https://matrix-construct.github.io/tuwunel/configuration/examples.html), and tells users to update their settings before 3.0, please?

---

What I tested:
- ran the nixos tests locally,
- compared the options in the diff against the example file,
- imported this changed module into my config with `disabledModules` and `imports` and checked that my server still starts up without any changes,
- checked the generated config file and it looks fine,
- updated my config file to the new format, deployed, and checked that everything worked fine.
