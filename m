From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature Request/Suggestion/RFC: `meta.antiFeatures`
Date: Sun, 05 Jul 2026 17:34:01 +0000
Message-ID: <538734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538734
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a number of... qualities... a program might posses that some users might not want. For example, while most nixpkgs packages disable telemetry where possible, some derivations that depend on upstream builds for various reasons (e.g. `firefox`, `vscode`) do not have telemetry disabled by default.

F-Droid is a good example, and also has a list of other anti-features that might be worth including: https://f-droid.org/docs/Anti-Features/, although the unfree &lt;insert thing here&gt;, no source since, and known vulnerability can be handled in nixpkgs using existing mechanisms. But the "Tethered Network Services", "Ads", and "Tracking" (although I would prefer "Telemetry") anti-features are probably worth bringing in.

Finally, in the context of NUR, I'd like to avoid limiting what people can package. One category of things that I guess it's possible someone might want to package that I would otherwise have to disallow is malware. I'd like a way for people to mark derivations as containing malware; this seems like a good mechanism to do that.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/538734
