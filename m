From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfitsio: fix CVE-2026-115504
Date: Fri, 30 Oct 2026 18:23:11 +0000
Message-ID: <578692.c6530356902@nixpkgs.nixlore.dev>
In-Reply-To: <578692@nixpkgs.nixlore.dev>
References: <578692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578692#issuecomment-6530356902
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cancelled the run, will take a very long time.

```
┣━ Dependency Graph showing 14 of 216 roots:
┃ ┌─ ⏵ cantor-26.08.2 (buildPhase) ⏱ 1m58s (∅ 3m4s)           
┃ ⏸ labplot-2.12.1                                            
┃ ⏸ octave-11.3.0-dicom-0.7.3 waiting for 1 ⏵                 
┃    ┌─ ⏵ octave-11.3.0 (configurePhase) ⏱ 4m10s              
┃ ┌─ ⏸ openems-0.0.36                                         
┃ ⏸ python3.14-python-csxcad-0.6.3                            
┃    ┌─ ⏵ chromium-unwrapped-156.0.8078.79 (buildPhase) ⏱ 4h59m30s
┃ ┌─ ⏸ chromium-156.0.8078.79                                 
┃ ⏸ repath-studio-0.4.27                                      
┃ ┌─ ⚠ python3.14-panel-1.9.4 failed with exit code 1 after ⏱ 4s in pythonRuntimeDepsCheckHook
┃ ⏸ python3.14-msticpy-3.0.2                                  
┃ ⏸ froide-0-unstable-2026-08-19 waiting for 1 ⚠              
┃    ┌─ ⏸ python3.14-drf-spectacular-0.30.0 waiting for 1 ⚠   
┃ ┌─ ⏸ froide-0-unstable-2026-08-19                           
┃ ├─ ⚠ python3.14-django-oauth-toolkit-3.3.0 failed with exit code 1 after ⏱ 2s in pytestCheckPhase
┃ ├─ ⚠ python3.14-django-filer-3.4.4 failed with exit code 1 after ⏱ 2s in pythonRuntimeDepsCheckHook
┃ ⏸ froide-govplan-0-unstable-2025-07-14                      
┃ ┌─ ⚠ python3.13-panel-1.9.4 failed with exit code 1 after ⏱ 4s in pythonRuntimeDepsCheckHook
┃ ⏸ python3.13-msticpy-3.0.2                                  
┃ ┌─ ⏸ python3.13-casatools-6.7.5.18 waiting for 1 ⚠          
┃ ⏸ python3.13-casatasks-6.7.5.18                             
┃    ┌─ ⚠ casacpp-6.7.5.18 failed with exit code 2 after ⏱ 2m52s in buildPhase
┃ ┌─ ⏸ python3.14-casatools-6.7.5.18                          
┃ ⏸ python3.14-casatasks-6.7.5.18                             
┃ ⏵ sumo-1.28.0 (buildPhase) ⏱ 6m39s                          
┃ ⏵ python3.13-nvidia-dali-2.4.0 (buildPhase) ⏱ 2h8m34s       
┃        │       │       │     │ ↓ 16 │     │ cache.nixos.org (https)
┗━ ∑ ⏵ 7 │ ✔ 261 │ ⏸ 201 │ ↓ 0 │ ↓ 16 │ ⏸ 0 │ ⏱ 4h59m41s             ^C

```
