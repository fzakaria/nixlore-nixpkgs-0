From: "jjramsey" <jjramsey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: writePython3Bin should support wrapper hooks
Date: Thu, 17 Jul 2025 17:49:43 +0000
Message-ID: <426161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426161
X-GitHub-Login: jjramsey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One catch with using `writePython3Bin` is that there's limited support for the case where a script depends on a module that needs one or more environment variables usually provided by a hook such as `wrapGAppsHook`. So far, the only option is to use the `makeWrapperArgs` argument to individually set such variables, as shown in an example here: https://discourse.nixos.org/t/struggling-with-nixos-cant-figure-out-how-to-get-some-apps-to-work-without-crude-hacks/66224/15

---
GitHub: https://github.com/NixOS/nixpkgs/issues/426161
