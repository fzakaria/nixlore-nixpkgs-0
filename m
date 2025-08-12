From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Heroic: fix helper programs
Date: Tue, 12 Aug 2025 12:15:02 +0000
Message-ID: <432183.r3110311842@nixpkgs.nixlore.dev>
In-Reply-To: <432183@nixpkgs.nixlore.dev>
References: <432183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432183#pullrequestreview-3110311842
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything functioning correctly as far as I can tell.

What's the maintenance you have in mind for all these different package versions? I can see things getting out of hand quickly with all the updates done to these components.

A bit out of my wheelhouse on this. Trying to understand if this is the best approach for the Heroic package. It just feels like there might be an easier way to do this. I looked around nixpkgs to see other examples of 'latest' vs. 'versioned' components. There are packages like `podofo` and `uhttpmock` which have distinct packages per version. In `openrct2`, the dependencies are built into the same derivation (though those are just `fetchurl`). Would it be desirable to do that for Heroic? Probably need someone more experienced than me to chime in on this.

## `nixpkgs-review` result for [#432183](https://github.com/NixOS/nixpkgs/pull/432183)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 432183`

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/16907509795

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- comet-gog
- comet-gog_0_2_0
- galaxy-dummy-service_0_2_0
- heroic
- heroic-epic-integration_0_3
- heroic-unwrapped

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- comet-gog
- comet-gog_0_2_0
- galaxy-dummy-service_0_2_0
- heroic-epic-integration_0_3

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- comet-gog
- comet-gog_0_2_0
- galaxy-dummy-service_0_2_0
- heroic-epic-integration_0_3

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- comet-gog
- comet-gog_0_2_0
- galaxy-dummy-service_0_2_0
- heroic-epic-integration_0_3
