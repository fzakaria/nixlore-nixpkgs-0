From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hyperv: Fix hotplug and IO scheduler warnings on boot
Date: Tue, 02 Dec 2025 20:33:11 +0000
Message-ID: <467257.r3532004230@nixpkgs.nixlore.dev>
In-Reply-To: <467257@nixpkgs.nixlore.dev>
References: <467257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467257#pullrequestreview-3532004230
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR fixes boot warnings on Hyper-V guest systems by addressing two issues: preventing spurious error messages during CPU/memory hotplug events and replacing the deprecated `elevator=noop` kernel parameter.

- Adds state checks to hotplug udev rules to only modify offline hardware
- Removes deprecated `elevator=noop` kernel parameter
- Adds targeted udev rule to disable IO scheduler for Hyper-V virtual disks

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
