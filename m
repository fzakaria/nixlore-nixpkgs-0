From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Move reference documentation for lib.types into nixpkgs manual
Date: Fri, 28 Aug 2026 14:10:24 +0000
Message-ID: <557399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557399
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The documentation should be maintained in doc-comments such as we do it for every other lib function.

- Use the same pipeline we already have to extract the doc-comments.
- The module system is part of `nixpkgs > lib`. Hence the logical placement makes sense.
- Keep the content, move the source.
- For a graceful migration a migration note in the nixos manual should be placed, once the types are not there anymore. (People got used to it and might be surprised now when they don't find it.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/557399
