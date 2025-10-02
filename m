From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx: rust modules support
Date: Thu, 02 Oct 2025 16:45:59 +0000
Message-ID: <448031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448031
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nginx has support for modules/plugins written in rust through the use of https://github.com/nginx/ngx-rust

Sadly the use of `ngx-rust` requires the `objs` directory of a nginx build to be available.
I'd like to add a new output to the nginx build to export the `objs` directory to support those builds. Would that be something acceptable?

Note: I haven't found anything in nixpkgs at the moment that would support that, but it could be I missed something. Please accept my apologies for the noise if so.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/448031
