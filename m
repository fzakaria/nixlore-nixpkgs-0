From: "robertjakub" <robertjakub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Graylog: tracking issue
Date: Thu, 12 Mar 2026 18:10:28 +0000
Message-ID: <499333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499333
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

graylog available in nixos is vendor EOLed.

- [ ] mark for removal: #501237 
- [ ] 25.11: backport 6.3.10 (EOL: June 30, 2026)  #499866
- [ ] 25.11: remove 6.0/6.1 #499866
- [ ] 26.05: graylog-7.0 #500165 
- [ ] 26.05: should we also keep the 6.3? 
- [ ] 26.05: remove previous versions 
- [ ] 26.05: graylog module: refactor to be compliant with RFC42. (#144575) #500165 
- [ ] 26.05: graylog module: add a warnings / aliases for old options. #500165 
- [ ] 26.05: graylog module: secrets outside the nix store (#24288) #500165 
- [ ] 26.05: graylog plugins: check for obsolete/update
- [ ] new package: graylog-sidecar 
- [ ] new package: graylog-enterprise (versioning?)
- [ ] new package: graylog-forwarder 
- [ ] new package: graylog-datanode (with the integrated modified opensearch)

CC: @bbenno @eetwas 

my playground: https://github.com/robertjakub/nixdev/tree/main/graylog

---
GitHub: https://github.com/NixOS/nixpkgs/issues/499333
