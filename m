From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Docs: Remove maintainer callouts for implementation from user facing docs
Date: Wed, 21 Oct 2026 16:11:12 +0000
Message-ID: <576904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576904
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The job of our documentation is to help users understand and use nixpkgs.

The following should be written into issues, (maybe sparsely referenced from documentation if they are important enough) 

Here is a list of excerpts sitting in our docs since years:

- This needs a better name than config!
- quite frankly, a dumping ground of ad-hoc settings
- Please help us triage these flags and give them better homes!
- This perhaps never ought to be used, but it is included for consistency
- But in the future that may not be the case for sake of matching cross
- we could get automatic notifications about potential vulnerabilities for users in the future.
- but for historical continuity
- haskell.section.md 15 TODO markers are they resolved? Better format: i.e one issue with a tasklist and delete them from the docs source? cc @NixOS/haskell  could you clean the haskell docs from these kind of things? 
- [...] This is the most future proof sentence I could come up with while Nix itself does not yet make use of this.
- This isn't currently enforced, but could be in the future.
- This probably seems a bit obtuse, but so is the bash code that actually implements it! 
- They're confusing in very different ways so... hopefully if something doesn't make sense in one presentation, it will in the other!

cc: @trespaul maybe we can also use vale to catch `TODO`, `we should` and other obvious todo-framings. 

These sentences do not help new users; Its also very unlikely a maintainer remembers to remove them once they are resolved. An issue can be worked on and closed when done.

Actions to discuss & take:

- [ ] Drop the framing
   - Ping people who put it there -> should this create an issue?
   - If they do not react the sentence gets dropped
- [ ] Prevent the problem from sneaking in again
   - Vale as best automated effort
   - Do not show this pattern as precedent.
   - ? 

--- 

EDIT removed because it doesn't fit:

- arguably a historical mistake 
   - still not ideal because its someone's subjective opinion

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576904
