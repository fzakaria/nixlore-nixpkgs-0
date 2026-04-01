From: "calliecameron" <calliecameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improve section formatting in the manuals
Date: Wed, 01 Apr 2026 08:20:30 +0000
Message-ID: <505642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505642
X-GitHub-Login: calliecameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the nixpkgs and nixos manuals, the current formatting makes it difficult to tell where sections and subsections begin and end. Suggested changes:

- The different heading levels have extremely similar formatting. Change the font size or some other property of the text to better distinguish them
- Add a visual marker e.g. an hr or big blank space, between sections. Currently there's a line between a section's table of contents and text, but nothing between a section's header and the end of the previous section
- Add numbering to headers, e.g. '1. A Section', '1.1 A Subsection', to make it clear what's what even without style changes

It might also be helpful to generate a multi-page version of the manuals. Single-page is useful for searching, but back/forward on chrome on android doesn't reliably jump to the right place on the long single page.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505642
